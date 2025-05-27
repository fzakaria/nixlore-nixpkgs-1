From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Tue, 27 May 2025 11:07:54 +0000
Message-ID: <410836.r2870637559@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#pullrequestreview-2870637559
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When trying `mcpo --port 8000 --api-key "top-secret" -- uvx mcp-server-time --local-timezone=America/New_York` I get a huge wall of errors telling me that `pydantic_core` is not present. Can you investigate it? 

Also remove the duplicated `pytest` (which is not needed since `pytestCheckHook` is present
