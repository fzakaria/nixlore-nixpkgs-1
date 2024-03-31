From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin
Date: Sun, 31 Mar 2024 18:51:34 +0000
Message-ID: <300521.c2028871858@nixpkgs.nixlore.dev>
In-Reply-To: <300521@nixpkgs.nixlore.dev>
References: <300521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300521#issuecomment-2028871858
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last times I built rustc on Ventura in a sandbox, I did not run into this issue, which makes me think it's a Sonoma thing and perhaps the original author just typo'd.
