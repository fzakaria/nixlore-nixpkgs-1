From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngs: init at 0.2.16
Date: Fri, 10 Jan 2025 09:04:11 +0000
Message-ID: <345886.c2582114168@nixpkgs.nixlore.dev>
In-Reply-To: <345886@nixpkgs.nixlore.dev>
References: <345886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345886#issuecomment-2582114168
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Linux since it tries to download dependencies at build time. https://paste.fliegendewurst.eu/aC1y0c.log

(Since you enabled the Darwin sandbox you should see the same error?)
