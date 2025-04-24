From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Thu, 24 Apr 2025 18:13:55 +0000
Message-ID: <400930.c2828492627@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2828492627
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this, as I understand we packaged a fallback core but we still allow for downloaded cores? In case wouldn't we still require lua in edopro? 

* What happens if all we have is an outdated arm version and it downloads a new x86 version?
* What happens if theres an incorrect fallback?
