From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 08 Jul 2025 12:51:17 +0000
Message-ID: <421200.c3048829710@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3048829710
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Prince213 , 

not sure if `stripJavaArchivesHook` is strictly needed since we are using a prebuilt binary, but I’ve added it just in case. It shouldn’t cause any issues even if it has no effect.
 
 
Have made the necessary changes. Thank you!
