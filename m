From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Thu, 13 Nov 2025 01:09:19 +0000
Message-ID: <380691.c3524638123@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3524638123
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > See homepage missing from a lot of the plugins in generated.json and some have a weird page listed. How is that being fetched? Don't we have that from the master list or is this supposed to be more helpful meta information scrubbed from somewhere?
>
> That is a homepage that is explicitly set on GitHub, not sure if setting it to the repo URL by default makes sense
> https://private-user-images.githubusercontent.com/68118654/475221005-9b596749-d8ce-44a6-940e-7c1a5aa0f6b2.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjI5OTYxNjcsIm5iZiI6MTc2Mjk5NTg2NywicGF0aCI6Ii82ODExODY1NC80NzUyMjEwMDUtOWI1OTY3NDktZDhjZS00NGE2LTk0MGUtN2MxYTVhYTBmNmIyLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTExMTMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUxMTEzVDAxMDQyN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTk2MmRlMDdkNmUwZTFmMDM2ZGYwYjU1N2I0MTdkOTU4ZDg3MDBkNjJmMjcyMzdhZmMxZmNkMTFmNjQyYWFlNDMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.9VwyeEX-J3HUeDjfgoMiSJgXo_Y7-amKTLp96lJnKWE
>
> > (Sorry, still haven't reviewed the python, yet... just cursory stuff since it's end of my work day and my eyes are getting tired.)
>
> Np, I also just returned from work and got some time to work on this

Many other packages set the homepage to the source repo if there's no official website, so I think using the repo URL if no homepage is provided would be fine.
