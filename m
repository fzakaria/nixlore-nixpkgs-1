From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Wed, 27 Nov 2024 14:31:52 +0000
Message-ID: <359307.c2504029328@nixpkgs.nixlore.dev>
In-Reply-To: <359307@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#issuecomment-2504029328
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://private-user-images.githubusercontent.com/68118654/390449200-20c03fad-7a56-4a63-a069-027a402e567b.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzI3MTgxODksIm5iZiI6MTczMjcxNzg4OSwicGF0aCI6Ii82ODExODY1NC8zOTA0NDkyMDAtMjBjMDNmYWQtN2E1Ni00YTYzLWEwNjktMDI3YTQwMmU1NjdiLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDExMjclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMTI3VDE0MzEyOVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTU3ZTA0ZThiYmZjOGNiODM0YTI3NjQ4ZjA2NTVjYjU5OWNjMDlkYmE1YTlhNzlmYTJhMTg5ODkwMGYxMDk3N2UmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.KreyZsdOnW52fnr-PiHyCeW4bEPUboSlIK33_V4lIM0) (https://github.com/NixOS/nixpkgs/compare/2535b852eb1d77e493a30d3fdd0bd6b32868ffcd..d7c99c538fa956e660b874a6227cb01e9f9c8a19#diff-f1dfa85814fd1fb6e8b26a9c4b4f28585ba1020401c12600e17e781a931daadbL2668)
> 
> Why?

Because that's not the purpose of this PR. I could pull out some of the nvimRequireCheck stuff out of the main PR where they are just single item tests, I suppose. But, I was hoping declaring the nvimRequireCheck manually would be more out of necessity than a normal thing so we can validate as much as possible.
