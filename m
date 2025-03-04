From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make nix.settings.system-features default mergeable again
Date: Tue, 04 Mar 2025 15:38:43 +0000
Message-ID: <383052.c2698057176@nixpkgs.nixlore.dev>
In-Reply-To: <383052@nixpkgs.nixlore.dev>
References: <383052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383052#issuecomment-2698057176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello i believe this is not entirely related to your changes but i cant get the result of the system-features evaluation:
> 
> ![image](https://private-user-images.githubusercontent.com/74963545/414223950-0756d533-b8a2-42c0-a041-48308c920688.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDExMDI5NTcsIm5iZiI6MTc0MTEwMjY1NywicGF0aCI6Ii83NDk2MzU0NS80MTQyMjM5NTAtMDc1NmQ1MzMtYjhhMi00MmMwLWEwNDEtNDgzMDhjOTIwNjg4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAzMDQlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMzA0VDE1MzczN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTI4OTg3MzViOTgxYThhOTM1MzIzNmUwNTQ2YWEzODg3OGFkZjFiODhkNDk4OWM5MzM0ZmI0NTYzZDg5NGM5MTUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.7LiSGrit_fwgRJnQlhkGRpZ75VV2LqeyYIFLLTw-K-U)
> 
> But `nix flake check` doesn't raise any errors.

Not sure what you are trying to do. You are querying a different option from what I changed.
