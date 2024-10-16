From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 14:20:31 +0000
Message-ID: <348973.c2416990103@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#issuecomment-2416990103
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just force bind /var on activation at that point, which is also probably fine, but ehhhhh I don't know how I feel about any of this anymore, there's no good way out.
