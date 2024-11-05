From: "VachaganGrigoryan" <VachaganGrigoryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Tue, 05 Nov 2024 07:54:57 +0000
Message-ID: <345125.c2456469249@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2456469249
X-GitHub-Login: VachaganGrigoryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AppleSeedTrees that works on mine too, Arch Linux `6.11.5-arch1-1` with `local/microsoft-edge-stable-bin 130.0.2849.56-1`,
> 
> the HubApps file is missing from the new profile, but it will survive microsoft-edge upgrade, I downgrade to 126 (which works fine, then upgrade to 130, and still fine, but when i create new profile in 130, the sidebar didnt works)
> 
> ![image](https://private-user-images.githubusercontent.com/8409391/380559574-029b08f0-c5ae-4a23-8bb9-e48b40b7252a.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzA3OTM1NDYsIm5iZiI6MTczMDc5MzI0NiwicGF0aCI6Ii84NDA5MzkxLzM4MDU1OTU3NC0wMjliMDhmMC1jNWFlLTRhMjMtOGJiOS1lNDhiNDBiNzI1MmEucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MTEwNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDExMDVUMDc1NDA2WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9NzQ0ODQ3YzJhMTI1MzQzZmNjNmZiZThhY2MyZjYzZWI5OGJlMzUwOWUzZWJlZWEzNjRiMzNiZmEwOGZkMzNmNSZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.2KgaIjkxiYpZLaxAq2PmiGOFMZtdItWM-rYFoaLxj28)
> 
> I think all the hubapps file is the same ? (i attach HubApps file, just remove the .txt, github doesnt support uploading it)
> 
> [HubApps.txt](https://github.com/user-attachments/files/17536771/HubApps.txt)

This is working on Ubuntu 24.04
