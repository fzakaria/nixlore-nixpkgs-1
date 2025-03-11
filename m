From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam-repository: remove broken/unnecessary patch
Date: Tue, 11 Mar 2025 10:24:54 +0000
Message-ID: <388471.c2713552266@nixpkgs.nixlore.dev>
In-Reply-To: <388471@nixpkgs.nixlore.dev>
References: <388471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388471#issuecomment-2713552266
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this has been here since the beginning, maybe @sternenseemann or @vbgl has some insight into why it was added like this?

I assume what we want to do is to replace `"curl"` with `"${curl}/bin/curl"` instead to make sure curl is available.
