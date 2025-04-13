From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kopia-ui: unable to open repository:"rclone": executable file not found in $PATH
Date: Sun, 13 Apr 2025 17:27:48 +0000
Message-ID: <398298.c2800043056@nixpkgs.nixlore.dev>
In-Reply-To: <398298@nixpkgs.nixlore.dev>
References: <398298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398298#issuecomment-2800043056
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I believe this shouldn't be caused by KopiaUI; KopiaUI just calls kopia internally, it shouldn't touch rclone itself. Does connecting to an rclone remote via the CLI work? I believe it should fail as well
