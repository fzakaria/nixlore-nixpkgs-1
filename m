From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Wed, 14 Aug 2024 17:57:21 +0000
Message-ID: <310708.c2289482740@nixpkgs.nixlore.dev>
In-Reply-To: <310708@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#issuecomment-2289482740
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason behind why keep using `.type` instead of `.package` option? Current implementation makes harder to change proper package version. I had to override it because of the reason.
