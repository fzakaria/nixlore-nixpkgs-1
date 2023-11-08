From: "John Lotoski" <john.lotoski@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add all available AWS regions
Date: Wed, 08 Nov 2023 23:28:04 +0000
Message-ID: <266354.patch.2591ab5a4cdf@nixpkgs.nixlore.dev>
In-Reply-To: <266354@nixpkgs.nixlore.dev>
References: <266354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266354/commits/2591ab5a4cdf31359e5eb01759ccae493055ad70
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/create-amis.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
index 0c1656efaf1c..9789f0f3e79e 100755
--- a/nixos/maintainers/scripts/ec2/create-amis.sh
+++ b/nixos/maintainers/scripts/ec2/create-amis.sh
@@ -35,16 +35,22 @@ var ${regions:=
          ap-northeast-2
          ap-northeast-3
          ap-south-1
+         ap-south-2
          ap-southeast-1
          ap-southeast-2
          ap-southeast-3
+         ap-southeast-4
          ca-central-1
          eu-central-1
+         eu-central-2
          eu-north-1
          eu-south-1
+         eu-south-2
          eu-west-1
          eu-west-2
          eu-west-3
+         il-central-1
+         me-central-1
          me-south-1
          sa-east-1
          us-east-1
