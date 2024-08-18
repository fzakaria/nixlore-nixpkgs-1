From: "mairs8" <mairs8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: 0.17.0 -> 0.17.0-unstable-2024-08-12
Date: Sun, 18 Aug 2024 19:37:48 +0000
Message-ID: <334814.c2295367722@nixpkgs.nixlore.dev>
In-Reply-To: <334814@nixpkgs.nixlore.dev>
References: <334814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334814#issuecomment-2295367722
X-GitHub-Login: mairs8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will probably be a couple days if the eval succeeds. the last one just failed a couple hours ago.
> 
> https://hydra.nixos.org/jobset/nixos/trunk-combined/evals
> 
> ![image](https://private-user-images.githubusercontent.com/8109138/358930341-a1145e9a-42ee-4a79-9558-ad08640e0b97.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjQwMDk2MzIsIm5iZiI6MTcyNDAwOTMzMiwicGF0aCI6Ii84MTA5MTM4LzM1ODkzMDM0MS1hMTE0NWU5YS00MmVlLTRhNzktOTU1OC1hZDA4NjQwZTBiOTcucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDgxOCUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDA4MThUMTkyODUyWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ZmY0MTRhNzM2MDhkYjVlZGRhN2Y5NzI1MjY0YWZlYmFjMWNkMjg3ZjZiODBmODRhNWQ0YzQ4YWZkZTcwODQ0NCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.hSFEbOWlQED7NfSwPq2czALt7PiRbuJL_R3_Cp8xQzE)
> 
> 1. shows the jobs required to finish the current eval - if you refresh you will see it lower.
> 2. is the current eval that is progressing
> 3. is the just failed eval  (you can see it took 2 days to get to failure)

thanks, this is really helpful. one final question, how do you know 8a33541 relates to this issue update?
