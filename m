From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subs2cia: init at 0.4.2
Date: Tue, 11 Jun 2024 21:01:15 +0000
Message-ID: <263958.c2161594835@nixpkgs.nixlore.dev>
In-Reply-To: <263958@nixpkgs.nixlore.dev>
References: <263958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263958#issuecomment-2161594835
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use pythonImportsCheck and swap the order for the two commits? You most likely will have to migrate to by-name as well due to the new CI checks
