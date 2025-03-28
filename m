From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] code-cursor: fix updateScript
Date: Fri, 28 Mar 2025 17:29:50 +0000
Message-ID: <392431.c2762003354@nixpkgs.nixlore.dev>
In-Reply-To: <392431@nixpkgs.nixlore.dev>
References: <392431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392431#issuecomment-2762003354
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente The issue is the script reports to stdout rather than stderr. I made it also output the stdout on failure and you can see

```
--- SHOWING STDOUT LOG FOR cursor-0.45.14 ----------------------

https://www.cursor.com/api/download
Linux version (0.47.9) and Darwin version (0.47.8) do not match


--- SHOWING ERROR LOG FOR cursor-0.45.14 ----------------------
```
