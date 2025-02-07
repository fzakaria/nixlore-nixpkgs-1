From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 20:45:27 +0000
Message-ID: <373863.c2644092837@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644092837
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building OK for me, but I'm getting an error when running it. Are you able to replicate?
> 
> `One or more vital systems failed to initialize. Make sure libsdl2 and libgl/libglu are accessible.`
> 
> ![image](https://private-user-images.githubusercontent.com/37268985/411077797-f8cb8102-0f23-4789-bd5d-3ca092e47f49.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Mzg5NjEwMTMsIm5iZiI6MTczODk2MDcxMywicGF0aCI6Ii8zNzI2ODk4NS80MTEwNzc3OTctZjhjYjgxMDItMGYyMy00Nzg5LWJkNWQtM2NhMDkyZTQ3ZjQ5LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAyMDclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMjA3VDIwMzgzM1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTczZmU5NzA4MDQ4NzYwNjc4ZWIzMjkyNWI5YTY4N2ZmYjc4ZmEzOWRjZWQ1MWQ0YzIxZjM4YmRlZTdhZjFkZDEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.yJCIN0Q40FQw1hkco-Frk-5QYC1Joc2f_lfrlkSJpD8)
> 
> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 373863`
> 
> ### `x86_64-linux`
> ✅ 1 package built:

Hmm, it's loading for me, even running the same review command. 

![image](https://github.com/user-attachments/assets/aa9428ff-4514-4071-84a4-d9d00d65b3f9)


I guess your system isn't loading the FHS env? I'm not sure what you're doing different from me. I don't have sdl2 or glu in my global nixos config.
