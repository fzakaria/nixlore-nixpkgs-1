From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lomiri.lomiri*: Init online accounts manager & settings plugin
Date: Wed, 11 Mar 2026 16:58:19 +0000
Message-ID: <340391.c4040678618@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391#issuecomment-4040678618
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be picking this back up. New `lomiri-calendar-app` -> [`lomiri-addressbook-app`](https://github.com/NixOS/nixpkgs/pull/498884) -> `lomiri-online-accounts`.

> Inching closer to a working state, but still not really done.
> 
> ![Bildschirmfoto_2024-09-29_21-16-30](https://private-user-images.githubusercontent.com/23431373/371885216-9f2f7978-1a4f-4a76-b883-36823fd87d4a.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzMyNDY2NTYsIm5iZiI6MTc3MzI0NjM1NiwicGF0aCI6Ii8yMzQzMTM3My8zNzE4ODUyMTYtOWYyZjc5NzgtMWE0Zi00YTc2LWI4ODMtMzY4MjNmZDg3ZDRhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjAzMTElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwMzExVDE2MjU1NlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTUwMzA4YTliNmE5NTNiMDllODQ4ODQ3N2VkN2FmMzkxYmU1ODIxMjNiMzIzZTFhMjIzNjI5MzRjOTI3OTAxZTkmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.0IT2YXNjOjTiiRrT0QIEl8XhpDs0VbEsAMRJilQrr7w)

https://gitlab.com/ubports/development/core/lomiri-online-accounts/-/blob/fa85981a06495fe2eec0790506c78b6cd4962ceb/online-accounts-ui/src/provider-request.cpp#L145

Might need a wrapper similar to LSS: Collect paths belonging to plugins via `lndir` into a single directory, and wrap `lomiri-online-accounts-ui` with a custom envvar pointing to that dir.
