From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] present: fix crash caused by dependency
Date: Thu, 17 Oct 2024 08:49:50 +0000
Message-ID: <348837.c2418942368@nixpkgs.nixlore.dev>
In-Reply-To: <348837@nixpkgs.nixlore.dev>
References: <348837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348837#issuecomment-2418942368
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is entirely broken, this should be backported. There's no point in stability if you cannot use the thing at all.

@vendion could you test this PR and report whether it works for you?
