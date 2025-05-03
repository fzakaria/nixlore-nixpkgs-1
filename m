From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Sat, 03 May 2025 18:31:19 +0000
Message-ID: <403417.c2848749625@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2848749625
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for review. I'm still in conversation with upstream to investigate the issue on x86_64-darwin, but we've decided that this really does not need to prevent releasing this, as there will likely be very few users on that platform. 

Will do an update as soon as we have figured out why it fails there.
