From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Sat, 25 Nov 2023 14:02:04 +0000
Message-ID: <268685.c1826329731@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#issuecomment-1826329731
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lock files are indeed tiny, but i think linebreaks could be welcome. gnomeExtensions recently [added line breaks](https://github.com/piegamesde/nixpkgs/blob/a44cede2d721e1b746829411051b97f6975ae470/pkgs/desktops/gnome/extensions/update-extensions.py#L285) to their json file to make inspecting diffs and performing merges easier
