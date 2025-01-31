From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 17:41:51 +0000
Message-ID: <368739.c2627887334@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2627887334
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> USB stick

Ah I see, didn't factor those things before, will consider those things now.

> physical/geometrical shape/size of the hull/external body of the laptops in question

Ahh now i see what you mean, the physical dimensions of the drive isn't necessary to fit properly due to the confinement of the bottom cover regardless of compatibility being fine for everything.

> delete the sqlite file

Not that i am complaining but wont nixos recreate the file again when i do nixos-rebuild switch?
Assuming Nixos doesnt build properly or cant recreate the data, wouldnt the max loss be related to the pgadmin (postgreSQL) data?
or is there something more to it?
