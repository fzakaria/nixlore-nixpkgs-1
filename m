From: "Spoonbaker" <Spoonbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-autoupdate: init at 1.2.30
Date: Fri, 05 Jan 2024 16:42:46 +0000
Message-ID: <271752.c1878961873@nixpkgs.nixlore.dev>
In-Reply-To: <271752@nixpkgs.nixlore.dev>
References: <271752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271752#issuecomment-1878961873
X-GitHub-Login: Spoonbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it's a better version of what I did. I think it might make sense to replace the existing package instead of making a new one; the old one is nearly 3 years out of date, and I think this should be a drop-in replacement.
