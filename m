From: "UnderTheCarpet" <UnderTheCarpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 19:06:47 +0000
Message-ID: <358085.c2495623879@nixpkgs.nixlore.dev>
In-Reply-To: <358085@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#issuecomment-2495623879
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with the newly shipped assets for grease pencil? After building this PR locally, running blender and trying to draw something there are no brushes available and in the console I get:
```
./result/bin/blender
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_vertex.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
Warning: Unable to open '/nix/store/hhs3b7gdwa9wfzkgz6d3q9b6bzxgazf9-blender-4.3.0/share/blender/4.3/datafiles/assets/brushes/essentials_brushes-gp_draw.blend': No such file or directory
```
