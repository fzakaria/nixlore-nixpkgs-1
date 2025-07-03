From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gaphor: freezes because of dependency version mismatch
Date: Thu, 03 Jul 2025 09:25:56 +0000
Message-ID: <421953.c3031551022@nixpkgs.nixlore.dev>
In-Reply-To: <421953@nixpkgs.nixlore.dev>
References: <421953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421953#issuecomment-3031551022
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report! We’ll backport #422020 and #420165 to 25.05 to fix this issue.
