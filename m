From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Fri, 03 Oct 2025 13:10:55 +0000
Message-ID: <381032.c3365634096@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-3365634096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not help your case, it only changes what the application sees the mounts as being. Actual writes to the store will still fail.
