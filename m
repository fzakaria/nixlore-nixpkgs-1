From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 19:37:12 +0000
Message-ID: <300028.c2027663625@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027663625
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[According to this](https://github.com/tukaani-project/xz/issues/92#issuecomment-2027621996), previous commits have code that is only now being executed in >=5.6. I don't think trusting previous versions implicitly is a good idea.
