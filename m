From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk{,-flutter}
Date: Fri, 14 Mar 2025 08:54:27 +0000
Message-ID: <389638.c2724038195@nixpkgs.nixlore.dev>
In-Reply-To: <389638@nixpkgs.nixlore.dev>
References: <389638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389638#issuecomment-2724038195
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a bad commit (0d534853a55b) I did revert the suspected rust 1.84.1 -> 1.85.0 bump, but that didn't fix the build so something else must've broken it.
