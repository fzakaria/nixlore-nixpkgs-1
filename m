From: "jasper-war" <jasper-war@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kopia-ui: unable to open repository:"rclone": executable file not found in $PATH
Date: Sun, 13 Apr 2025 19:01:43 +0000
Message-ID: <398298.c2800079018@nixpkgs.nixlore.dev>
In-Reply-To: <398298@nixpkgs.nixlore.dev>
References: <398298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398298#issuecomment-2800079018
X-GitHub-Login: jasper-war
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably right. It must have been a path issue. I tried a lot of environment variables and parameters to try and fix the gtk_widget_get_scale_factor issue. After I got that pinned down and removed all other attempts at fixes, I can now connect again to rclone from kopia-ui.
