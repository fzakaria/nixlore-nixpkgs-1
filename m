From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: add icon dependency to fix crashing
Date: Thu, 25 Jul 2024 21:59:18 +0000
Message-ID: <327234.c2251467547@nixpkgs.nixlore.dev>
In-Reply-To: <327234@nixpkgs.nixlore.dev>
References: <327234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327234#issuecomment-2251467547
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this likely doesn't work, you have to wrap the entrypoint to ensure the icons are there available at runtime
