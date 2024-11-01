From: "ndw" <ndw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Fri, 01 Nov 2024 15:07:57 +0000
Message-ID: <352804.c2452035510@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2452035510
X-GitHub-Login: ndw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can probably arrange a separate test target that doesn't use `saxonche`. That's just for the Python wrapper.

I can also investigate making the schemas a submodule; then they wouldn't need to be downloaded.
