From: "yawn3k" <yawn3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Thu, 24 Apr 2025 16:32:50 +0000
Message-ID: <400723.c2828222330@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#issuecomment-2828222330
X-GitHub-Login: yawn3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Getting this error while trying to export.
> > ![image](https://private-user-images.githubusercontent.com/55912204/437005919-15ced3b2-7f49-43a5-8305-0125219bc858.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDU1MTAwMDAsIm5iZiI6MTc0NTUwOTcwMCwicGF0aCI6Ii81NTkxMjIwNC80MzcwMDU5MTktMTVjZWQzYjItN2Y0OS00M2E1LTgzMDUtMDEyNTIxOWJjODU4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA0MjQlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNDI0VDE1NDgyMFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWIyNjcwZjIwZWM1ZWNhMzNjZmYxOTQzZDUzYWViNGViOWFiZGFmN2E3MDU2MjFmZDk4NTAxNmM2OTc0YmE1NjMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.WJm5pOaskJEGCyGy4MNN_iwZgdF4nOcIFhB2VAe3CAA)
> 
> should be fixed now

I've tried doing the exact same thing myself but that did not work. This happens when trying to export a .MLV video into most if not all codecs i believe. For me it was happening for CinemaDNG, H264, TIFF and PNG. I didn't get a single video exported so i assume its for all of them.
