From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 14:47:23 +0000
Message-ID: <368048.c2562851251@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2562851251
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like tabby just released a new version. It doesn't build because the patch files need to be changed. I have started a [PR upstream](https://github.com/Eugeny/tabby/pull/10118) to use electron 32. Until then, lets just stick to 1.0.215.
