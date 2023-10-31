From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Function for transforming store path contents
Date: Tue, 31 Oct 2023 11:11:11 +0000
Message-ID: <264541.c1787004199@nixpkgs.nixlore.dev>
In-Reply-To: <264541@nixpkgs.nixlore.dev>
References: <264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264541#issuecomment-1787004199
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems enough to document that one can arbitrarily transform store paths at build time. We already have plenty of shell scripting helpers, no need to add another interface for general computation.
