From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Tue, 02 Dec 2025 09:43:00 +0000
Message-ID: <318777.c3601127833@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-3601127833
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we provide an option to build postgres against [a pinned collation ](https://github.com/awslabs/compat-collation-for-glibc) similar to how Amazon AWS RDS does it as described [here](https://aws.amazon.com/de/blogs/database/manage-collation-changes-in-postgresql-on-amazon-aurora-and-amazon-rds/)?
Then users could opt in to that behavior and get stable indices (at the cost of not getting updates to collations)
