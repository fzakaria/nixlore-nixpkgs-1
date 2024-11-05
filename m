From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: mark cross-compile as broken
Date: Tue, 05 Nov 2024 16:54:26 +0000
Message-ID: <353865.c2457698502@nixpkgs.nixlore.dev>
In-Reply-To: <353865@nixpkgs.nixlore.dev>
References: <353865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353865#issuecomment-2457698502
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixable by putting a build -> build compiler into depsBuildBuild.
