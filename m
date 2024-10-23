From: "basilgood" <basilgood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-screenshot: obscure error when $HOME/Pictures/Screenshots does not exist
Date: Wed, 23 Oct 2024 09:40:58 +0000
Message-ID: <341113.c2431518394@nixpkgs.nixlore.dev>
In-Reply-To: <341113@nixpkgs.nixlore.dev>
References: <341113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341113#issuecomment-2431518394
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a nixos bug, but it's default from rofi-screenshot.
You can choose where to save screenshots with a environment variable: `$ROFI_SCREENSHOT_DIR`
or by default it save here: `$XDG_PICTURES_DIR/Screenshots` means `~/Pictures/Screenshots`
but it doesn't make the Screenshots dir for you.
Documentation and code here: https://github.com/ceuk/rofi-screenshot
