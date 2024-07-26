From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LemonLime
Date: Fri, 26 Jul 2024 09:26:29 +0000
Message-ID: <329546.c2252336043@nixpkgs.nixlore.dev>
In-Reply-To: <329546@nixpkgs.nixlore.dev>
References: <329546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329546#issuecomment-2252336043
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * It seems to find the compiler within the path, when you have them available
> 
> > Running within `nix-shell -p gcc`:
> 
> ![image](https://private-user-images.githubusercontent.com/53050011/352125786-fac25625-8bc7-45bf-81f6-73f63b4b7b0a.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjE5ODYyNTUsIm5iZiI6MTcyMTk4NTk1NSwicGF0aCI6Ii81MzA1MDAxMS8zNTIxMjU3ODYtZmFjMjU2MjUtOGJjNy00NWJmLTgxZjYtNzNmNjNiNGI3YjBhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA3MjYlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNzI2VDA5MjU1NVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWUwYzJmMTcxMmRkNmQ3YzRkNjYzMjNlMDMzYTRiZDI5NTgzZjRhODRjNjc0ZWU2NzZkMjI0Njg4ODdiMTk2NjcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.24iphj7FIXSY2G-SpFKckf489x7505uS-g9W6qYk0BU)

@Sigmanificient It hardcode the path in config file, what will happen if gcc updates.
