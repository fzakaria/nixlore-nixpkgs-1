From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Fri, 21 Jun 2024 23:12:49 +0000
Message-ID: <316975.c2183568823@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2183568823
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I apologize if this is not the correct place for this, but did you get to try opencomposite apps - more specifically on nvidia? 

I was testing this out and found that opencomposite programs make wivrn crash on connection. 

After some troubleshooting with the lvra discord folks, someone there mentioned that monado-vulkan-layers is a dependency for that on nvidia and that that might be the cause (tbh I'm yet to test it tho). Could that be added here or should this be a separate package and PR instead? (if it's the latter I could try doing it I think, don't wanna bother you \^-^)
