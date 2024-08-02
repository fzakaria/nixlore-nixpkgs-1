From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.5 -> 0.3.9
Date: Fri, 02 Aug 2024 09:28:59 +0000
Message-ID: <331585.c2264961908@nixpkgs.nixlore.dev>
In-Reply-To: <331585@nixpkgs.nixlore.dev>
References: <331585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331585#issuecomment-2264961908
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I encountered mismatched hashes when using version 0.3.1
> 
> ![image](https://private-user-images.githubusercontent.com/31800073/354538085-66190750-3428-4b14-aec9-6f7e6413aa84.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjI1ODk3NTEsIm5iZiI6MTcyMjU4OTQ1MSwicGF0aCI6Ii8zMTgwMDA3My8zNTQ1MzgwODUtNjYxOTA3NTAtMzQyOC00YjE0LWFlYzktNmY3ZTY0MTNhYTg0LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA4MDIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwODAyVDA5MDQxMVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTBkZTIzZjgxMjU4NmI4MzZiN2Y0NDk3ZDBjZjZhNjllN2ZiZjY4M2Y4NTcyMzM4NjRhMDQyMWIwMzQ4NzcxMTImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.p7Uwmnfo1ZPF4z-NNwSMTedWradCu2bCv68vSj0vAC0)
> 
> Do you know any solutions :(

As a hack, you can work around it by using a version of nixpkgs before the merge:

```
nix shell github:nixos/nixpkgs/18951e72698a#ollama
```

The proper fix is this PR though: update ollama to 0.3.2.
