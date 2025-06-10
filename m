From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 11:55:32 +0000
Message-ID: <415209.c2958917669@nixpkgs.nixlore.dev>
In-Reply-To: <415209@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#issuecomment-2958917669
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Loads ISOs well, but in a test game, when I get this message:
> 
> ![image](https://private-user-images.githubusercontent.com/37268985/453441199-8bb0ae9a-8ece-42dd-ae56-dac8f66bf578.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDk1NTYyMTYsIm5iZiI6MTc0OTU1NTkxNiwicGF0aCI6Ii8zNzI2ODk4NS80NTM0NDExOTktOGJiMGFlOWEtOGVjZS00MmRkLWFlNTYtZGFjOGY2NmJmNTc4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA2MTAlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNjEwVDExNDUxNlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPThhZGZiZjY1MDZjNjliMTdkZjA1NTY2MDMyOTE3OWIzM2NkM2YwZDczODA1MmExZmJjODQ5YTY1MWUzMGIyYzImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.306-Oa3wuShgf_Qe-kLu1ujT39GzkjwM_MlgIGMjCs4)
> 
> It just crashes after relaunching xenia.
> 
> ```
> terminate called after throwing an instance of 'xe::kernel::reenter_exception'
> Aborted (core dumped)
> ```
> 
> Don't know if that's an expected upstream issue or nix packaging.

@keenanweaver Actually, there may be some hope after all. Looking at the error, it looks like you tried a dual disk test game, which may or may not work. Usually if it doesn't, you can use something like velocity to combine the ISOs. Not really on topic here, but wanted to give my two cents.
