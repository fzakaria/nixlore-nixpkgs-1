From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.30.2 -> 1.31.0
Date: Thu, 22 Aug 2024 11:32:29 +0000
Message-ID: <334417.c2304442890@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417#issuecomment-2304442890
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafkafk The AppArmor feature-gate; did you introduce that just for testing of "gates-as-attrs"? Can we remove it? :) Note that the CPUManager feature-gate is also deprecated, it just doesn't fail hard yet.
