From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 17 Mar 2024 01:53:03 +0000
Message-ID: <291897.c2002272377@nixpkgs.nixlore.dev>
In-Reply-To: <291897@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#issuecomment-2002272377
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"GPL2" is  ambiguous, it can refer to GPL2-Only or GPL2-Plus.
Then it makes few to no sense to make a list containing the ambiguous GPL2 and the inambiguous GPL2Plus.

https://www.gnu.org/licenses/identify-licenses-clearly.html.en

Either the `gpl2` should be removed or it should be changed to `gpl2Only`.

But I will not pursue this minor issue now.
