From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 13:37:13 +0000
Message-ID: <320698.c2176125298@nixpkgs.nixlore.dev>
In-Reply-To: <320698@nixpkgs.nixlore.dev>
References: <320698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698#issuecomment-2176125298
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to verify that it works just try to install the kernel I linked to (per the docs https://github.com/jupyter-java you have to `jbang install-kernel@jupyter-java`). It will fail without this change. Should be fine with it.
