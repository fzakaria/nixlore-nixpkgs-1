From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: fix cross with Clang
Date: Fri, 11 Oct 2024 16:28:07 +0000
Message-ID: <347711.c2407751395@nixpkgs.nixlore.dev>
In-Reply-To: <347711@nixpkgs.nixlore.dev>
References: <347711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347711#issuecomment-2407751395
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you feel strongly about this going to master not staging? Apparently this triggers a non-cross Linux rebuild of all the heavy stuff (LibreOffice, Chromium, …)
