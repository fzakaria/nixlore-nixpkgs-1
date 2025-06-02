From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 15:58:30 +0000
Message-ID: <379731.c2931379012@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2931379012
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I get:
> 
> ![image](https://private-user-images.githubusercontent.com/50095635/450294926-8d3af5a1-33e3-4114-91e0-18cef83c732e.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDg4ODAxNDUsIm5iZiI6MTc0ODg3OTg0NSwicGF0aCI6Ii81MDA5NTYzNS80NTAyOTQ5MjYtOGQzYWY1YTEtMzNlMy00MTE0LTkxZTAtMThjZWY4M2M3MzJlLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA2MDIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNjAyVDE1NTcyNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWYwMDViNDlmNTdjNmZmMjc4MDRiNGY2YjQ3MzQ5OWE2MWY3NDI1ZWFjZTQ0ZmQyZjE1ODU5MTA3NDI1MmU5OTImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.NEBt930WJ-scNm5ZTGSo3eh_RHqD_oW7ez9sMwKRb2A)
> 
> if I try to add an ssh key.

I believe this is due to the service not being enabled... So the socket will not start. Is there a way to automatically start a service that has been given in `systemd.packages`?
