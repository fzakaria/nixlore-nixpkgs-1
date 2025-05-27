From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Tue, 27 May 2025 11:53:32 +0000
Message-ID: <410836.c2912231226@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-2912231226
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying `mcpo --port 8000 --api-key "top-secret" -- uvx mcp-server-time --local-timezone=America/New_York` I get a huge wall of errors telling me that `pydantic_core` is not present. Can you investigate it?
> 
> Also remove the duplicated `pytest` (which is not needed since `pytestCheckHook` is present

Thank you, I have removed the duplicated `pytest` in the latest iteration.

However I am not able to reproduce `pydantic_core` missing in my x86_64-linux environment (ports are forwarded via vscode-server), and `pydantic_core` is not listed in [pyproject.toml of mcpo repo](https://github.com/open-webui/mcpo/blob/main/pyproject.toml).

![image](https://github.com/user-attachments/assets/04d70f1f-9d8c-47a2-b4bd-2657462d3bc0)
