From: "liaowang11" <liaowang11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Mon, 04 Nov 2024 01:56:03 +0000
Message-ID: <352795.c2453699156@nixpkgs.nixlore.dev>
In-Reply-To: <352795@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#issuecomment-2453699156
X-GitHub-Login: liaowang11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this don't work.
> https://private-user-images.githubusercontent.com/20698483/382221044-77d5a979-6f9a-4132-9526-7a3888948723.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzA2ODU0NzUsIm5iZiI6MTczMDY4NTE3NSwicGF0aCI6Ii8yMDY5ODQ4My8zODIyMjEwNDQtNzdkNWE5NzktNmY5YS00MTMyLTk1MjYtN2EzODg4OTQ4NzIzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDExMDQlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMTA0VDAxNTI1NVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWQ2YWY1MGEzNTdmM2QwZTgzOGRlYzBhZWQ1MWViMDgyNDY3MmExYjdjYTRjMTUxYzM5YjEzYzFhZmNkZjM2YjYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.jr96FcTg34iVmc-zDzfHj2FtTV7GAIZAMBC4x2szCwc

Yes, This still does not work on intel mac, I'm still trying to troubleshoot the culprit.
