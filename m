From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: stateless configuration
Date: Thu, 26 Oct 2023 09:38:22 +0000
Message-ID: <262767.c1780763848@nixpkgs.nixlore.dev>
In-Reply-To: <262767@nixpkgs.nixlore.dev>
References: <262767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262767#issuecomment-1780763848
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 Why should they be removed since the stateless configuration change? Are we expected to do these copies ourselves or what's up? :)

From what I understood if the files aren't there (in /etc/) iproute2 will fallback to using the package files from /lib/. So there's no point in copying them except for `rt_tables`.
