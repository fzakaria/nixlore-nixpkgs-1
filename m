From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages: ICU issues in several versions of NixOS
Date: Sun, 04 May 2025 00:08:02 +0000
Message-ID: <403945.c2848867587@nixpkgs.nixlore.dev>
In-Reply-To: <403945@nixpkgs.nixlore.dev>
References: <403945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403945#issuecomment-2848867587
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER [This commit](https://github.com/NixOS/nixpkgs/commit/9daef8fef075e38d1be163470b43386a8ff6301a) was applied to nixos-24.11, but 24.11 still uses the old ICU.

Is dotnet built using dotnet? If I am understanding correctly, this will make 24.11 dotnet runtimes use the new ICU, even though the system ICU is different?

Man this is complicated, I am going to take a break and drink some tea and let the experts figure it out! I appreciate you!
