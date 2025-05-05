From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] k3s: update to latest versions
Date: Mon, 05 May 2025 19:56:49 +0000
Message-ID: <404341.c2852187320@nixpkgs.nixlore.dev>
In-Reply-To: <404341@nixpkgs.nixlore.dev>
References: <404341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404341#issuecomment-2852187320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to reproduce failure of `k3s.airgap-images.k3s_1_30` in `aarch64-linux`.
> 
> ![image](https://private-user-images.githubusercontent.com/5861043/440514684-4945cb2d-f9e4-47f5-98cb-a6847c04298d.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDY0NzUxODEsIm5iZiI6MTc0NjQ3NDg4MSwicGF0aCI6Ii81ODYxMDQzLzQ0MDUxNDY4NC00OTQ1Y2IyZC1mOWU0LTQ3ZjUtOThjYi1hNjg0N2MwNDI5OGQucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI1MDUwNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNTA1MDVUMTk1NDQxWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9MjUwMTk2OTQxZGVjMzM3MmU4N2JkY2U1NGM1M2NmZWZkNTJkZTYxNGVmYTEyOWY5N2RmODJlMDU2NDA4MDA1NCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.x4JMaAZ4Pv-W959Oc18AkoWjQPPfwGvXidrWLVSSVMI)

You probably want to share the full logs with `nix build -L`. I don't know how important the test is for k3s and what our stances on aarch64 support is, so please make a call.
