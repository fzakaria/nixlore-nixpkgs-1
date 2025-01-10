From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 10 Jan 2025 08:49:45 +0000
Message-ID: <368739.c2582083305@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2582083305
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi i just ran `nix store optimise`
And it cleared nearly around a Gb.
Nothing changed to be direct.

But i think i found some clue?
I was updating some of the packages yesterday (For learning and helping the community)
and i build a lot of packages basically.
For some reason the size has increased
![image](https://github.com/user-attachments/assets/d7fbd4b0-918d-4e50-aedb-1b867d83c6a8)
compared to the previously image in [here](https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577726372)
By 20+ Gb at that!
while the capacity is obv 22Gb...

Tell me if i am wrong but
I somehow feel that its something related to that which is causing Btrfs Balance issue.

Even in ncdu 
it has increased
Ran `sudo ncdu / --exclude /home --exclude /media`
![image](https://github.com/user-attachments/assets/44b9f872-a9c5-4261-b20a-f97841e52f68)
compared to [this](https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2578320174)
