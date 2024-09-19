From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: 0.44.1 -> 0.46.0
Date: Thu, 19 Sep 2024 02:40:16 +0000
Message-ID: <300108.c2359863132@nixpkgs.nixlore.dev>
In-Reply-To: <300108@nixpkgs.nixlore.dev>
References: <300108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300108#issuecomment-2359863132
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get two non-critical errors on startup, but the same errors appear with guitarix 0.44.1, so it's not relevant to this pull request.
> 
> ![image](https://private-user-images.githubusercontent.com/590517/320273860-010b4086-cb0b-499c-9c10-6ee43065ae24.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjY3MTM4MTYsIm5iZiI6MTcyNjcxMzUxNiwicGF0aCI6Ii81OTA1MTcvMzIwMjczODYwLTAxMGI0MDg2LWNiMGItNDk5Yy05YzEwLTZlZTQzMDY1YWUyNC5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjQwOTE5JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI0MDkxOVQwMjM4MzZaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT0wN2MzZTdjY2U4M2IxMmM1YTNiZWMxODRmNWFjZjU5MDAwZTA5MzUwNTVjN2RlMWRhN2E2NGJlODNkM2U1NjM4JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZhY3Rvcl9pZD0wJmtleV9pZD0wJnJlcG9faWQ9MCJ9.jFFik9Vf8M0Po8tUsxgEjz-snMw2ksZzE-OUXaaBGB8)

Just remembered this. This occurs when ulimits are set too low IIUC.
