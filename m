From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Mon, 10 Jun 2024 05:57:28 +0000
Message-ID: <318383.c2157328885@nixpkgs.nixlore.dev>
In-Reply-To: <318383@nixpkgs.nixlore.dev>
References: <318383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318383#issuecomment-2157328885
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is System Integrity Protection not enabled in my set up ? How do I check ? ( i am not a mac guy )

You can run `csrutil status`. If it says something else than just `System Integrity Protection status: enabled.`.. then it's not.
