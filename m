From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.1 EAP -> 2024.1.3
Date: Thu, 06 Jun 2024 19:23:16 +0000
Message-ID: <313940.c2153251842@nixpkgs.nixlore.dev>
In-Reply-To: <313940@nixpkgs.nixlore.dev>
References: <313940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313940#issuecomment-2153251842
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing I would add: GitHub Copilot plugin login seems to fail with PHPStorm or RustRover. But it works on IDEs installed via jetbrains-toolbox. Could you check? I am guessing this could be a permission error.
> 
> ![image](https://private-user-images.githubusercontent.com/50095635/337385655-1647e9b8-4e63-41df-9a40-812cf73a8d3a.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTc3MDIwMTEsIm5iZiI6MTcxNzcwMTcxMSwicGF0aCI6Ii81MDA5NTYzNS8zMzczODU2NTUtMTY0N2U5YjgtNGU2My00MWRmLTlhNDAtODEyY2Y3M2E4ZDNhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA2MDYlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNjA2VDE5MjE1MVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTcyNDQ5N2ZjZjQ4NWRiMDJkMTUwNTI0YzU4OThhOWFmYmYyMDkwOTExMTNiODNiZGIwMDUzMGY5NDM2M2RkMDcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.pXmcEn84pNKz_Rib3FyIw4t6JqF0BmzsCkJP69GJG94)
> 
> ![image](https://private-user-images.githubusercontent.com/50095635/337385623-a1cee486-bfde-4f50-a3ed-c33f4d48a8d3.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTc3MDIwMTEsIm5iZiI6MTcxNzcwMTcxMSwicGF0aCI6Ii81MDA5NTYzNS8zMzczODU2MjMtYTFjZWU0ODYtYmZkZS00ZjUwLWEzZWQtYzMzZjRkNDhhOGQzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA2MDYlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNjA2VDE5MjE1MVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWU0MjBjNWI3YTVlN2RkNTk2ZDFjOTM3ODQxMTcxNGY3OGFhZTk4YjU3ODA4MWZiMTZkNWUzN2UzNTdiNDI5YTgmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.skoR4BXQVrcwAJsuf__0D98Cxdfz7AFg2hcgU99am3g)

Just tested using a build of RustRover from this PR: 
![image](https://github.com/NixOS/nixpkgs/assets/1499810/ba931145-4480-44f3-a31c-ee98bc67892c)

I assume you are using the Copilot plugin from the IDE marketplace/plugin settings and not from nix based on your description? Because this is copilot installed from the Marketplace/plugin settings.
