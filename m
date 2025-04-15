From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab: fix
Date: Tue, 15 Apr 2025 12:34:32 +0000
Message-ID: <398837.c2804905002@nixpkgs.nixlore.dev>
In-Reply-To: <398837@nixpkgs.nixlore.dev>
References: <398837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398837#issuecomment-2804905002
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mkdir is completely unnecessary now I think:  https://github.com/NixOS/nixpkgs/pull/372979 (https://github.com/NixOS/nixpkgs/pull/398846)
