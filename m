From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fixed build
Date: Sat, 30 Mar 2024 05:53:03 +0000
Message-ID: <299975.c2027930918@nixpkgs.nixlore.dev>
In-Reply-To: <299975@nixpkgs.nixlore.dev>
References: <299975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299975#issuecomment-2027930918
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I can think of is to keep the final derivation tree smaller. But R is huge already, so it has little effect.
