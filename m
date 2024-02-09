From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix impure dependency on /bin/sh
Date: Fri, 09 Feb 2024 21:30:49 +0000
Message-ID: <287550.c1936629923@nixpkgs.nixlore.dev>
In-Reply-To: <287550@nixpkgs.nixlore.dev>
References: <287550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287550#issuecomment-1936629923
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default symlink is merely a compromise; not every system has `/bin/sh`. Why would we _intentionally_ leave in impurity in the case of waybar?
