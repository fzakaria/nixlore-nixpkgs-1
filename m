From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Fri, 10 Nov 2023 15:05:52 +0000
Message-ID: <266635.c1805902902@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1805902902
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rb2k I'm still working on some things. Currently I'm trying to figure out how I can make the Python bindings of libdnf importable by Python, that doesn't seem to work yet.

Yeah, the Python bindings and generation always caused me headaches. Before we went with microdnf, I tried to get 'proper' dnf (3) to compile and ran into issues in that area. That being said, dnf4 might have less 'problem surface'. Fingers crossed :)
