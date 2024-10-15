From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `system.autoUpgrade` still exist?
Date: Tue, 15 Oct 2024 15:12:48 +0000
Message-ID: <343996.c2414236298@nixpkgs.nixlore.dev>
In-Reply-To: <343996@nixpkgs.nixlore.dev>
References: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996#issuecomment-2414236298
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can autoUpgrade without updating the lock file. This way you only pull your own configuration changes.
