From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce 10.13 ICU
Date: Tue, 12 Dec 2023 04:42:38 +0000
Message-ID: <273010.c1851291317@nixpkgs.nixlore.dev>
In-Reply-To: <273010@nixpkgs.nixlore.dev>
References: <273010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273010#issuecomment-1851291317
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was my understanding that the plan was to drop darwin.ICU. Nothing depends on it except for qt5.qtwebkit. Everything else uses the top-level icu package.
