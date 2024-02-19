From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.openai: 1.11.0 -> 1.12.0
Date: Mon, 19 Feb 2024 11:00:45 +0000
Message-ID: <287983.c1952205419@nixpkgs.nixlore.dev>
In-Reply-To: <287983@nixpkgs.nixlore.dev>
References: <287983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287983#issuecomment-1952205419
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287983` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- sasview
- sasview.dist
- shell-genie
- shell-genie.dist

  100 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- datasette (python311Packages.datasette)
- datasette.dist (python311Packages.datasette.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- github-to-sqlite (python311Packages.github-to-sqlite)
- github-to-sqlite.dist (python311Packages.github-to-sqlite.dist)
- home-assistant-component-tests.openai_conversation
- imaginer
- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- maigret
- maigret.dist
- manim
- manim.dist
- open-interpreter (python311Packages.open-interpreter)
- open-interpreter.dist (python311Packages.open-interpreter.dist)
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python311Packages.click-default-group
- python311Packages.click-default-group.dist
- python311Packages.datasette-publish-fly
- python311Packages.datasette-publish-fly.dist
- python311Packages.datasette-template-sql
- python311Packages.datasette-template-sql.dist
- python311Packages.fastapi-sso
- python311Packages.fastapi-sso.dist
- python311Packages.greynoise
- python311Packages.greynoise.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.image-diff
- python311Packages.image-diff.dist
- python311Packages.karton-mwdb-reporter
- python311Packages.karton-mwdb-reporter.dist
- python311Packages.langchain
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.mwdblib
- python311Packages.mwdblib.dist
- python311Packages.prisma
- python311Packages.prisma.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.resend
- python311Packages.resend.dist
- s3-credentials (python311Packages.s3-credentials)
- s3-credentials.dist (python311Packages.s3-credentials.dist)
- python311Packages.sqlite-migrate
- python311Packages.sqlite-migrate.dist
- sqlite-utils (python311Packages.sqlite-utils)
- sqlite-utils.dist (python311Packages.sqlite-utils.dist)
- python311Packages.ward
- python311Packages.ward.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.click-default-group
- python312Packages.click-default-group.dist
- python312Packages.github-to-sqlite
- python312Packages.github-to-sqlite.dist
- python312Packages.greynoise
- python312Packages.greynoise.dist
- python312Packages.image-diff
- python312Packages.image-diff.dist
- python312Packages.karton-mwdb-reporter
- python312Packages.karton-mwdb-reporter.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.mwdblib
- python312Packages.mwdblib.dist
- python312Packages.openai
- python312Packages.openai.dist
- python312Packages.prisma
- python312Packages.prisma.dist
- python312Packages.resend
- python312Packages.resend.dist
- python312Packages.sqlite-migrate
- python312Packages.sqlite-migrate.dist
- python312Packages.sqlite-utils
- python312Packages.sqlite-utils.dist
- shot-scraper
- shot-scraper.dist
