From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Mon, 17 Jun 2024 13:22:17 +0000
Message-ID: <320528.c2173385871@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2173385871
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Bisect

On bisect's 1st commit (18100dc6c2d14d96af8e0620a47039a4dff3a058) (50%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/d1888d90-0913-47ce-96c8-230248ec5f23)

Assuming it is bad:

Bisects 2 commit (83383ab4a5fccde72e998c3d5daa7d29cc46428b) (25%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/6422406d-483f-481b-8214-86de00f80582)

Bisects 3 commit (9441fc25d1b6af4d2323549221e5eb17bb26f6bd) (12.5%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/b0856531-1678-42eb-a15f-4ebdd72283b4)

Bisects 4 commit (c8a59e248cd98043acef79aa5f62e0ad6c158e71) (6.25%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/56b34757-12e7-4623-8b98-53cd03766ae7)

Bisects 5 commit (32ff037fe3ca4c8c875e24b1f17a55d228214cba) (3.125%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/7ac1fd8a-4690-4f24-8b8c-7f2c212086e0)

Bisect 6 commit (fd6717fe5d99191b7befb22b665364607ee1ac1f) (1.562%)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/da6db03b-b6fb-4685-a539-2b7153906c98)

...

Seems linear growth?
