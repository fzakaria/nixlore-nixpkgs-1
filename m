From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Thu, 05 Sep 2024 16:50:35 +0000
Message-ID: <332423.c2332209208@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2332209208
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "interesting" log message on build:
> 
> !["WARN using --force I sure hope you know what you are doing"](https://private-user-images.githubusercontent.com/9433472/364872454-70358c68-7c44-49f4-a2e1-59318e6d6f6a.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjU1NTUxNzcsIm5iZiI6MTcyNTU1NDg3NywicGF0aCI6Ii85NDMzNDcyLzM2NDg3MjQ1NC03MDM1OGM2OC03YzQ0LTQ5ZjQtYTJlMS01OTMxOGU2ZDZmNmEucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDkwNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDA5MDVUMTY0NzU3WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9NGNlMzVmYjBmOGJmOWI2MTQ1ZmNmMjNjNmFkMDAxYmUxNmQ5MGNhM2NhZTg1MGRkMDg4NTcyMjRjZDM1NTA3NiZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.AR8S9KgDdsoImgfHpcA_Ctx9_jyo4A0PyLgOddAcF-o)

That's from `pnpm.fetchDeps`. `--force` just makes it download all node deps no matter the platform, processor and libc implementation.
